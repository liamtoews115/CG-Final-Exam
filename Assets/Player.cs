using UnityEngine;
using UnityEngine.InputSystem;

public class Player : MonoBehaviour
{
    Rigidbody rb;
    public GameObject projectile;
    public GameObject sword;
    public bool fire;   
    void Start()
    {
        rb = GetComponent<Rigidbody>();
    }

    // Update is called once per frame
    void Update()
    {
        if (Input.GetKeyDown(KeyCode.Space))
        {
            rb.AddForce(Vector3.up * 3,  ForceMode.Impulse);
            Debug.Log("Test");
        }

        if (Input.GetKey(KeyCode.A))
        {
            rb.linearVelocity = new Vector3(-2, 0, 0);
        }

        if (Input.GetKey(KeyCode.D))
        {
            rb.linearVelocity = new Vector3(2, 0, 0);
        }

        if (Input.GetMouseButtonDown(0))
        {
            Debug.Log("Mouse Down");
            Instantiate(sword, transform.position + new Vector3(0.4f,0.2f,0), sword.transform.rotation);
        }

        if (fire)
        {
            Instantiate(projectile, transform.position, transform.rotation);
            fire = false;
        }
    }
}
